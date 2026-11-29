import SceneKit
import UIKit

/// Soft HT SoftFlagOrangeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagOrangeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIWLBlooms(on: root)
        addIWLStems(on: root)
        addIWLLeaves(on: root)
        addIWLBees(on: root)
        addIWLDew(on: root)
        addIWLGrass(on: root)
        addIWLButterfly(on: root)
        addIWLStone(on: root)
        addIWLSoil(on: root)
        addIWLCloth(on: root)
        addIWLBase(on: root)
        addIWLShadow(on: root)
        polishSoftFlagOrangeMossCrestMaterials(on: root)
    }

    private static func addIWLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIWLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagOrangeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWLStems(on root: SCNNode) {
        if root.childNode(withName: "htIWLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagOrangeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIWLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagOrangeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIWLBees(on root: SCNNode) {
        if root.childNode(withName: "htIWLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagOrangeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWLDew(on root: SCNNode) {
        if root.childNode(withName: "htIWLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagOrangeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIWLGrass(on root: SCNNode) {
        if root.childNode(withName: "htIWLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagOrangeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIWLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIWLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagOrangeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIWLStone(on root: SCNNode) {
        if root.childNode(withName: "htIWLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagOrangeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIWLSoil(on root: SCNNode) {
        if root.childNode(withName: "htIWLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagOrangeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWLCloth(on root: SCNNode) {
        if root.childNode(withName: "htIWLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagOrangeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWLBase(on root: SCNNode) {
        if root.childNode(withName: "htIWLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagOrangeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIWLShadow(on root: SCNNode) {
        if root.childNode(withName: "htIWLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIWLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFlagOrangeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagOrangeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
