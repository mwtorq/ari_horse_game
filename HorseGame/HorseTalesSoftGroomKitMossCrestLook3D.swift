import SceneKit
import UIKit

/// Soft HT SoftGroomKitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATNBlooms(on: root)
        addATNStems(on: root)
        addATNLeaves(on: root)
        addATNBees(on: root)
        addATNDew(on: root)
        addATNGrass(on: root)
        addATNButterfly(on: root)
        addATNStone(on: root)
        addATNSoil(on: root)
        addATNCloth(on: root)
        addATNBase(on: root)
        addATNShadow(on: root)
        polishSoftGroomKitMossCrestMaterials(on: root)
    }

    private static func addATNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATNStems(on root: SCNNode) {
        if root.childNode(withName: "htATNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATNBees(on root: SCNNode) {
        if root.childNode(withName: "htATNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATNDew(on root: SCNNode) {
        if root.childNode(withName: "htATNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATNGrass(on root: SCNNode) {
        if root.childNode(withName: "htATNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATNStone(on root: SCNNode) {
        if root.childNode(withName: "htATNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATNSoil(on root: SCNNode) {
        if root.childNode(withName: "htATNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATNCloth(on root: SCNNode) {
        if root.childNode(withName: "htATNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATNBase(on root: SCNNode) {
        if root.childNode(withName: "htATNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATNShadow(on root: SCNNode) {
        if root.childNode(withName: "htATNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroomKitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
