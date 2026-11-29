import SceneKit
import UIKit

/// Soft HT SoftFavaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFavaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADPBlooms(on: root)
        addADPStems(on: root)
        addADPLeaves(on: root)
        addADPBees(on: root)
        addADPDew(on: root)
        addADPGrass(on: root)
        addADPButterfly(on: root)
        addADPStone(on: root)
        addADPSoil(on: root)
        addADPCloth(on: root)
        addADPBase(on: root)
        addADPShadow(on: root)
        polishSoftFavaRowMossCrestMaterials(on: root)
    }

    private static func addADPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFavaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADPStems(on root: SCNNode) {
        if root.childNode(withName: "htADPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFavaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFavaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADPBees(on root: SCNNode) {
        if root.childNode(withName: "htADPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFavaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADPDew(on root: SCNNode) {
        if root.childNode(withName: "htADPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFavaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADPGrass(on root: SCNNode) {
        if root.childNode(withName: "htADPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFavaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFavaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADPStone(on root: SCNNode) {
        if root.childNode(withName: "htADPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFavaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADPSoil(on root: SCNNode) {
        if root.childNode(withName: "htADPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFavaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADPCloth(on root: SCNNode) {
        if root.childNode(withName: "htADPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFavaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADPBase(on root: SCNNode) {
        if root.childNode(withName: "htADPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFavaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADPShadow(on root: SCNNode) {
        if root.childNode(withName: "htADPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFavaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFavaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
