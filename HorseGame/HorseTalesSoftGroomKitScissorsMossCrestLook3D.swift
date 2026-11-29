import SceneKit
import UIKit

/// Soft HT SoftGroomKitScissorsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitScissorsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKOBlooms(on: root)
        addHKOStems(on: root)
        addHKOLeaves(on: root)
        addHKOBees(on: root)
        addHKODew(on: root)
        addHKOGrass(on: root)
        addHKOButterfly(on: root)
        addHKOStone(on: root)
        addHKOSoil(on: root)
        addHKOCloth(on: root)
        addHKOBase(on: root)
        addHKOShadow(on: root)
        polishSoftGroomKitScissorsMossCrestMaterials(on: root)
    }

    private static func addHKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitScissorsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKOStems(on root: SCNNode) {
        if root.childNode(withName: "htHKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitScissorsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitScissorsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKOBees(on root: SCNNode) {
        if root.childNode(withName: "htHKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitScissorsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKODew(on root: SCNNode) {
        if root.childNode(withName: "htHKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitScissorsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitScissorsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitScissorsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKOStone(on root: SCNNode) {
        if root.childNode(withName: "htHKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitScissorsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitScissorsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitScissorsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKOBase(on root: SCNNode) {
        if root.childNode(withName: "htHKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitScissorsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitScissorsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitScissorsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
