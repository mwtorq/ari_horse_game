import SceneKit
import UIKit

/// Soft HT SoftSesame accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSesameLook3D {

    static func applyAll(on root: SCNNode) {
        addSseBlooms(on: root)
        addSseStems(on: root)
        addSseLeaves(on: root)
        addSseBees(on: root)
        addSseDew(on: root)
        addSseGrass(on: root)
        addSseButterfly(on: root)
        addSseStone(on: root)
        addSseSoil(on: root)
        addSseCloth(on: root)
        addSseBase(on: root)
        addSseShadow(on: root)
        polishSoftSesameMaterials(on: root)
    }

    private static func addSseBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSseBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSesameBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSseStems(on root: SCNNode) {
        if root.childNode(withName: "htSseStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSesameStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSseLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSseLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSesameLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSseBees(on root: SCNNode) {
        if root.childNode(withName: "htSseBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSesameBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSseDew(on root: SCNNode) {
        if root.childNode(withName: "htSseDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSesameDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSseGrass(on root: SCNNode) {
        if root.childNode(withName: "htSseGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSesameGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSseButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSseButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSesameButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSseStone(on root: SCNNode) {
        if root.childNode(withName: "htSseStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSesameStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSseSoil(on root: SCNNode) {
        if root.childNode(withName: "htSseSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSesameSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSseCloth(on root: SCNNode) {
        if root.childNode(withName: "htSseCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSesameCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSseBase(on root: SCNNode) {
        if root.childNode(withName: "htSseBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSesameBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSseShadow(on root: SCNNode) {
        if root.childNode(withName: "htSseShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSseShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSesameShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSesameMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
