import SceneKit
import UIKit

/// Soft HT SoftPrairieMimosaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieMimosaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAVBlooms(on: root)
        addAAVStems(on: root)
        addAAVLeaves(on: root)
        addAAVBees(on: root)
        addAAVDew(on: root)
        addAAVGrass(on: root)
        addAAVButterfly(on: root)
        addAAVStone(on: root)
        addAAVSoil(on: root)
        addAAVCloth(on: root)
        addAAVBase(on: root)
        addAAVShadow(on: root)
        polishSoftPrairieMimosaMossCrestMaterials(on: root)
    }

    private static func addAAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieMimosaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAVStems(on root: SCNNode) {
        if root.childNode(withName: "htAAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieMimosaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieMimosaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAVBees(on root: SCNNode) {
        if root.childNode(withName: "htAAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieMimosaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAVDew(on root: SCNNode) {
        if root.childNode(withName: "htAAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieMimosaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieMimosaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieMimosaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAVStone(on root: SCNNode) {
        if root.childNode(withName: "htAAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieMimosaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieMimosaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieMimosaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAVBase(on root: SCNNode) {
        if root.childNode(withName: "htAAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieMimosaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAVShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieMimosaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieMimosaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
