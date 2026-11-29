import SceneKit
import UIKit

/// Soft HT SoftGroomKitApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroomKitApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHKYBlooms(on: root)
        addHKYStems(on: root)
        addHKYLeaves(on: root)
        addHKYBees(on: root)
        addHKYDew(on: root)
        addHKYGrass(on: root)
        addHKYButterfly(on: root)
        addHKYStone(on: root)
        addHKYSoil(on: root)
        addHKYCloth(on: root)
        addHKYBase(on: root)
        addHKYShadow(on: root)
        polishSoftGroomKitApronMossCrestMaterials(on: root)
    }

    private static func addHKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroomKitApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKYStems(on root: SCNNode) {
        if root.childNode(withName: "htHKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroomKitApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroomKitApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHKYBees(on root: SCNNode) {
        if root.childNode(withName: "htHKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroomKitApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKYDew(on root: SCNNode) {
        if root.childNode(withName: "htHKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroomKitApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroomKitApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroomKitApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHKYStone(on root: SCNNode) {
        if root.childNode(withName: "htHKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroomKitApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKYBase(on root: SCNNode) {
        if root.childNode(withName: "htHKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHKYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGroomKitApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroomKitApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
