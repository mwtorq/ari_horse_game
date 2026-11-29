import SceneKit
import UIKit

/// Soft HT SoftIbisMarshMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIbisMarshMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEauBlooms(on: root)
        addEauStems(on: root)
        addEauLeaves(on: root)
        addEauBees(on: root)
        addEauDew(on: root)
        addEauGrass(on: root)
        addEauButterfly(on: root)
        addEauStone(on: root)
        addEauSoil(on: root)
        addEauCloth(on: root)
        addEauBase(on: root)
        addEauShadow(on: root)
        polishSoftIbisMarshMossCrestMaterials(on: root)
    }

    private static func addEauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIbisMarshMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEauStems(on root: SCNNode) {
        if root.childNode(withName: "htEauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIbisMarshMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIbisMarshMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEauBees(on root: SCNNode) {
        if root.childNode(withName: "htEauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIbisMarshMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEauDew(on root: SCNNode) {
        if root.childNode(withName: "htEauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIbisMarshMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEauGrass(on root: SCNNode) {
        if root.childNode(withName: "htEauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIbisMarshMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIbisMarshMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEauStone(on root: SCNNode) {
        if root.childNode(withName: "htEauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIbisMarshMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEauSoil(on root: SCNNode) {
        if root.childNode(withName: "htEauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIbisMarshMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEauCloth(on root: SCNNode) {
        if root.childNode(withName: "htEauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIbisMarshMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEauBase(on root: SCNNode) {
        if root.childNode(withName: "htEauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIbisMarshMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEauShadow(on root: SCNNode) {
        if root.childNode(withName: "htEauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEauShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIbisMarshMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIbisMarshMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
