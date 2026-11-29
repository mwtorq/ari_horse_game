import SceneKit
import UIKit

/// Soft HT SoftSwordBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwordBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACRBlooms(on: root)
        addACRStems(on: root)
        addACRLeaves(on: root)
        addACRBees(on: root)
        addACRDew(on: root)
        addACRGrass(on: root)
        addACRButterfly(on: root)
        addACRStone(on: root)
        addACRSoil(on: root)
        addACRCloth(on: root)
        addACRBase(on: root)
        addACRShadow(on: root)
        polishSoftSwordBeanMossCrestMaterials(on: root)
    }

    private static func addACRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwordBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACRStems(on root: SCNNode) {
        if root.childNode(withName: "htACRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwordBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwordBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACRBees(on root: SCNNode) {
        if root.childNode(withName: "htACRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwordBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACRDew(on root: SCNNode) {
        if root.childNode(withName: "htACRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwordBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACRGrass(on root: SCNNode) {
        if root.childNode(withName: "htACRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwordBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwordBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACRStone(on root: SCNNode) {
        if root.childNode(withName: "htACRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwordBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACRSoil(on root: SCNNode) {
        if root.childNode(withName: "htACRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwordBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACRCloth(on root: SCNNode) {
        if root.childNode(withName: "htACRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwordBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACRBase(on root: SCNNode) {
        if root.childNode(withName: "htACRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwordBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACRShadow(on root: SCNNode) {
        if root.childNode(withName: "htACRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACRShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwordBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwordBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
