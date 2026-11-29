import SceneKit
import UIKit

/// Soft HT SoftSpikeGayfeatherCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpikeGayfeatherCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSgfBlooms(on: root)
        addSgfStems(on: root)
        addSgfLeaves(on: root)
        addSgfBees(on: root)
        addSgfDew(on: root)
        addSgfGrass(on: root)
        addSgfButterfly(on: root)
        addSgfStone(on: root)
        addSgfSoil(on: root)
        addSgfCloth(on: root)
        addSgfBase(on: root)
        addSgfShadow(on: root)
        polishSoftSpikeGayfeatherCrestMaterials(on: root)
    }

    private static func addSgfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSgfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpikeGayfeatherCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgfStems(on root: SCNNode) {
        if root.childNode(withName: "htSgfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpikeGayfeatherCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSgfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpikeGayfeatherCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSgfBees(on root: SCNNode) {
        if root.childNode(withName: "htSgfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpikeGayfeatherCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgfDew(on root: SCNNode) {
        if root.childNode(withName: "htSgfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpikeGayfeatherCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSgfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSgfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpikeGayfeatherCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSgfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSgfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpikeGayfeatherCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSgfStone(on root: SCNNode) {
        if root.childNode(withName: "htSgfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpikeGayfeatherCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSgfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSgfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeGayfeatherCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSgfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeGayfeatherCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgfBase(on root: SCNNode) {
        if root.childNode(withName: "htSgfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeGayfeatherCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSgfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSgfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSgfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpikeGayfeatherCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpikeGayfeatherCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
