import SceneKit
import UIKit

/// Soft HT SoftCreekFordMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreekFordMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAbmBlooms(on: root)
        addAbmStems(on: root)
        addAbmLeaves(on: root)
        addAbmBees(on: root)
        addAbmDew(on: root)
        addAbmGrass(on: root)
        addAbmButterfly(on: root)
        addAbmStone(on: root)
        addAbmSoil(on: root)
        addAbmCloth(on: root)
        addAbmBase(on: root)
        addAbmShadow(on: root)
        polishSoftCreekFordMossCrestMaterials(on: root)
    }

    private static func addAbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreekFordMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbmStems(on root: SCNNode) {
        if root.childNode(withName: "htAbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreekFordMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreekFordMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAbmBees(on root: SCNNode) {
        if root.childNode(withName: "htAbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreekFordMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbmDew(on root: SCNNode) {
        if root.childNode(withName: "htAbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreekFordMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htAbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreekFordMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreekFordMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAbmStone(on root: SCNNode) {
        if root.childNode(withName: "htAbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreekFordMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htAbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreekFordMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htAbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreekFordMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbmBase(on root: SCNNode) {
        if root.childNode(withName: "htAbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreekFordMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htAbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAbmShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreekFordMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreekFordMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
