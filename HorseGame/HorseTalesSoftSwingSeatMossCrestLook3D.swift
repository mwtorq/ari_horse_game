import SceneKit
import UIKit

/// Soft HT SoftSwingSeatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwingSeatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWejBlooms(on: root)
        addWejStems(on: root)
        addWejLeaves(on: root)
        addWejBees(on: root)
        addWejDew(on: root)
        addWejGrass(on: root)
        addWejButterfly(on: root)
        addWejStone(on: root)
        addWejSoil(on: root)
        addWejCloth(on: root)
        addWejBase(on: root)
        addWejShadow(on: root)
        polishSoftSwingSeatMossCrestMaterials(on: root)
    }

    private static func addWejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwingSeatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWejStems(on root: SCNNode) {
        if root.childNode(withName: "htWejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwingSeatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwingSeatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWejBees(on root: SCNNode) {
        if root.childNode(withName: "htWejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwingSeatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWejDew(on root: SCNNode) {
        if root.childNode(withName: "htWejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwingSeatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWejGrass(on root: SCNNode) {
        if root.childNode(withName: "htWejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwingSeatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwingSeatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWejStone(on root: SCNNode) {
        if root.childNode(withName: "htWejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwingSeatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWejSoil(on root: SCNNode) {
        if root.childNode(withName: "htWejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwingSeatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWejCloth(on root: SCNNode) {
        if root.childNode(withName: "htWejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwingSeatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWejBase(on root: SCNNode) {
        if root.childNode(withName: "htWejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwingSeatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWejShadow(on root: SCNNode) {
        if root.childNode(withName: "htWejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWejShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSwingSeatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwingSeatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
