import SceneKit
import UIKit

/// Soft HT SoftCompassDrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassDrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDsiBlooms(on: root)
        addDsiStems(on: root)
        addDsiLeaves(on: root)
        addDsiBees(on: root)
        addDsiDew(on: root)
        addDsiGrass(on: root)
        addDsiButterfly(on: root)
        addDsiStone(on: root)
        addDsiSoil(on: root)
        addDsiCloth(on: root)
        addDsiBase(on: root)
        addDsiShadow(on: root)
        polishSoftCompassDrawMossCrestMaterials(on: root)
    }

    private static func addDsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassDrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsiStems(on root: SCNNode) {
        if root.childNode(withName: "htDsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassDrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassDrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDsiBees(on root: SCNNode) {
        if root.childNode(withName: "htDsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassDrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsiDew(on root: SCNNode) {
        if root.childNode(withName: "htDsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassDrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassDrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassDrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDsiStone(on root: SCNNode) {
        if root.childNode(withName: "htDsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassDrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompassDrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompassDrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsiBase(on root: SCNNode) {
        if root.childNode(withName: "htDsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompassDrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDsiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCompassDrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassDrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
