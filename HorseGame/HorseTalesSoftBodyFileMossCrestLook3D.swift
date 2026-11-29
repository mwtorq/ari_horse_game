import SceneKit
import UIKit

/// Soft HT SoftBodyFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETVBlooms(on: root)
        addETVStems(on: root)
        addETVLeaves(on: root)
        addETVBees(on: root)
        addETVDew(on: root)
        addETVGrass(on: root)
        addETVButterfly(on: root)
        addETVStone(on: root)
        addETVSoil(on: root)
        addETVCloth(on: root)
        addETVBase(on: root)
        addETVShadow(on: root)
        polishSoftBodyFileMossCrestMaterials(on: root)
    }

    private static func addETVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETVStems(on root: SCNNode) {
        if root.childNode(withName: "htETVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETVBees(on root: SCNNode) {
        if root.childNode(withName: "htETVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETVDew(on root: SCNNode) {
        if root.childNode(withName: "htETVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETVGrass(on root: SCNNode) {
        if root.childNode(withName: "htETVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETVStone(on root: SCNNode) {
        if root.childNode(withName: "htETVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETVSoil(on root: SCNNode) {
        if root.childNode(withName: "htETVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBodyFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETVCloth(on root: SCNNode) {
        if root.childNode(withName: "htETVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBodyFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETVBase(on root: SCNNode) {
        if root.childNode(withName: "htETVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBodyFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETVShadow(on root: SCNNode) {
        if root.childNode(withName: "htETVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBodyFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
