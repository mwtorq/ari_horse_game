import SceneKit
import UIKit

/// Soft HT SoftArenaLetterHMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterHMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMVBlooms(on: root)
        addFMVStems(on: root)
        addFMVLeaves(on: root)
        addFMVBees(on: root)
        addFMVDew(on: root)
        addFMVGrass(on: root)
        addFMVButterfly(on: root)
        addFMVStone(on: root)
        addFMVSoil(on: root)
        addFMVCloth(on: root)
        addFMVBase(on: root)
        addFMVShadow(on: root)
        polishSoftArenaLetterHMossCrestMaterials(on: root)
    }

    private static func addFMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterHMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMVStems(on root: SCNNode) {
        if root.childNode(withName: "htFMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterHMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterHMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMVBees(on root: SCNNode) {
        if root.childNode(withName: "htFMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterHMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMVDew(on root: SCNNode) {
        if root.childNode(withName: "htFMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterHMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterHMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterHMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMVStone(on root: SCNNode) {
        if root.childNode(withName: "htFMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterHMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterHMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterHMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMVBase(on root: SCNNode) {
        if root.childNode(withName: "htFMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterHMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softArenaLetterHMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterHMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
