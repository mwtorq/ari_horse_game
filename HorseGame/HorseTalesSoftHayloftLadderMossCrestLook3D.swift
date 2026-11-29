import SceneKit
import UIKit

/// Soft HT SoftHayloftLadderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftLadderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSVBlooms(on: root)
        addGSVStems(on: root)
        addGSVLeaves(on: root)
        addGSVBees(on: root)
        addGSVDew(on: root)
        addGSVGrass(on: root)
        addGSVButterfly(on: root)
        addGSVStone(on: root)
        addGSVSoil(on: root)
        addGSVCloth(on: root)
        addGSVBase(on: root)
        addGSVShadow(on: root)
        polishSoftHayloftLadderMossCrestMaterials(on: root)
    }

    private static func addGSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftLadderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSVStems(on root: SCNNode) {
        if root.childNode(withName: "htGSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftLadderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftLadderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSVBees(on root: SCNNode) {
        if root.childNode(withName: "htGSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftLadderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSVDew(on root: SCNNode) {
        if root.childNode(withName: "htGSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftLadderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftLadderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftLadderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSVStone(on root: SCNNode) {
        if root.childNode(withName: "htGSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftLadderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftLadderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftLadderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSVBase(on root: SCNNode) {
        if root.childNode(withName: "htGSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftLadderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayloftLadderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftLadderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
