import SceneKit
import UIKit

/// Soft HT SoftDiplomaBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNMBlooms(on: root)
        addJNMStems(on: root)
        addJNMLeaves(on: root)
        addJNMBees(on: root)
        addJNMDew(on: root)
        addJNMGrass(on: root)
        addJNMButterfly(on: root)
        addJNMStone(on: root)
        addJNMSoil(on: root)
        addJNMCloth(on: root)
        addJNMBase(on: root)
        addJNMShadow(on: root)
        polishSoftDiplomaBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNMStems(on root: SCNNode) {
        if root.childNode(withName: "htJNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNMBees(on root: SCNNode) {
        if root.childNode(withName: "htJNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNMDew(on root: SCNNode) {
        if root.childNode(withName: "htJNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNMStone(on root: SCNNode) {
        if root.childNode(withName: "htJNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNMBase(on root: SCNNode) {
        if root.childNode(withName: "htJNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiplomaBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
