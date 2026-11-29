import SceneKit
import UIKit

/// Soft HT SoftShieldCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPMBlooms(on: root)
        addJPMStems(on: root)
        addJPMLeaves(on: root)
        addJPMBees(on: root)
        addJPMDew(on: root)
        addJPMGrass(on: root)
        addJPMButterfly(on: root)
        addJPMStone(on: root)
        addJPMSoil(on: root)
        addJPMCloth(on: root)
        addJPMBase(on: root)
        addJPMShadow(on: root)
        polishSoftShieldCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPMStems(on root: SCNNode) {
        if root.childNode(withName: "htJPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPMBees(on root: SCNNode) {
        if root.childNode(withName: "htJPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPMDew(on root: SCNNode) {
        if root.childNode(withName: "htJPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPMStone(on root: SCNNode) {
        if root.childNode(withName: "htJPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPMBase(on root: SCNNode) {
        if root.childNode(withName: "htJPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShieldCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
