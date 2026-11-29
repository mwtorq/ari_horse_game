import SceneKit
import UIKit

/// Soft HT SoftFarrierBayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierBayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBALBlooms(on: root)
        addBALStems(on: root)
        addBALLeaves(on: root)
        addBALBees(on: root)
        addBALDew(on: root)
        addBALGrass(on: root)
        addBALButterfly(on: root)
        addBALStone(on: root)
        addBALSoil(on: root)
        addBALCloth(on: root)
        addBALBase(on: root)
        addBALShadow(on: root)
        polishSoftFarrierBayMossCrestMaterials(on: root)
    }

    private static func addBALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierBayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBALStems(on root: SCNNode) {
        if root.childNode(withName: "htBALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierBayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierBayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBALBees(on root: SCNNode) {
        if root.childNode(withName: "htBALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierBayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBALDew(on root: SCNNode) {
        if root.childNode(withName: "htBALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierBayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBALGrass(on root: SCNNode) {
        if root.childNode(withName: "htBALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierBayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierBayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBALStone(on root: SCNNode) {
        if root.childNode(withName: "htBALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierBayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBALSoil(on root: SCNNode) {
        if root.childNode(withName: "htBALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBALCloth(on root: SCNNode) {
        if root.childNode(withName: "htBALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBALBase(on root: SCNNode) {
        if root.childNode(withName: "htBALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBALShadow(on root: SCNNode) {
        if root.childNode(withName: "htBALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBALShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFarrierBayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierBayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
