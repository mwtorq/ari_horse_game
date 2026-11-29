import SceneKit
import UIKit

/// Soft HT SoftBunnyTrailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBunnyTrailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbiBlooms(on: root)
        addMbiStems(on: root)
        addMbiLeaves(on: root)
        addMbiBees(on: root)
        addMbiDew(on: root)
        addMbiGrass(on: root)
        addMbiButterfly(on: root)
        addMbiStone(on: root)
        addMbiSoil(on: root)
        addMbiCloth(on: root)
        addMbiBase(on: root)
        addMbiShadow(on: root)
        polishSoftBunnyTrailMossCrestMaterials(on: root)
    }

    private static func addMbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBunnyTrailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbiStems(on root: SCNNode) {
        if root.childNode(withName: "htMbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBunnyTrailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBunnyTrailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbiBees(on root: SCNNode) {
        if root.childNode(withName: "htMbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBunnyTrailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbiDew(on root: SCNNode) {
        if root.childNode(withName: "htMbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBunnyTrailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBunnyTrailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBunnyTrailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbiStone(on root: SCNNode) {
        if root.childNode(withName: "htMbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBunnyTrailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBunnyTrailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBunnyTrailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbiBase(on root: SCNNode) {
        if root.childNode(withName: "htMbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBunnyTrailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbiShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBunnyTrailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBunnyTrailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
