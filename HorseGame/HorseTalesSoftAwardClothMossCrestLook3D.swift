import SceneKit
import UIKit

/// Soft HT SoftAwardClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJAFBlooms(on: root)
        addJAFStems(on: root)
        addJAFLeaves(on: root)
        addJAFBees(on: root)
        addJAFDew(on: root)
        addJAFGrass(on: root)
        addJAFButterfly(on: root)
        addJAFStone(on: root)
        addJAFSoil(on: root)
        addJAFCloth(on: root)
        addJAFBase(on: root)
        addJAFShadow(on: root)
        polishSoftAwardClothMossCrestMaterials(on: root)
    }

    private static func addJAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAFStems(on root: SCNNode) {
        if root.childNode(withName: "htJAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJAFBees(on root: SCNNode) {
        if root.childNode(withName: "htJAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAFDew(on root: SCNNode) {
        if root.childNode(withName: "htJAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJAFStone(on root: SCNNode) {
        if root.childNode(withName: "htJAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAFBase(on root: SCNNode) {
        if root.childNode(withName: "htJAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJAFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAwardClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
