import SceneKit
import UIKit

/// Soft HT SoftCoreBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXIBlooms(on: root)
        addJXIStems(on: root)
        addJXILeaves(on: root)
        addJXIBees(on: root)
        addJXIDew(on: root)
        addJXIGrass(on: root)
        addJXIButterfly(on: root)
        addJXIStone(on: root)
        addJXISoil(on: root)
        addJXICloth(on: root)
        addJXIBase(on: root)
        addJXIShadow(on: root)
        polishSoftCoreBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXIStems(on root: SCNNode) {
        if root.childNode(withName: "htJXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXIBees(on root: SCNNode) {
        if root.childNode(withName: "htJXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXIDew(on root: SCNNode) {
        if root.childNode(withName: "htJXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXIStone(on root: SCNNode) {
        if root.childNode(withName: "htJXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXISoil(on root: SCNNode) {
        if root.childNode(withName: "htJXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXICloth(on root: SCNNode) {
        if root.childNode(withName: "htJXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXIBase(on root: SCNNode) {
        if root.childNode(withName: "htJXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoreBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
