import SceneKit
import UIKit

/// Soft HT SoftFrostGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFweBlooms(on: root)
        addFweStems(on: root)
        addFweLeaves(on: root)
        addFweBees(on: root)
        addFweDew(on: root)
        addFweGrass(on: root)
        addFweButterfly(on: root)
        addFweStone(on: root)
        addFweSoil(on: root)
        addFweCloth(on: root)
        addFweBase(on: root)
        addFweShadow(on: root)
        polishSoftFrostGuardMossCrestMaterials(on: root)
    }

    private static func addFweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFweStems(on root: SCNNode) {
        if root.childNode(withName: "htFweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFweBees(on root: SCNNode) {
        if root.childNode(withName: "htFweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFweDew(on root: SCNNode) {
        if root.childNode(withName: "htFweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFweGrass(on root: SCNNode) {
        if root.childNode(withName: "htFweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFweStone(on root: SCNNode) {
        if root.childNode(withName: "htFweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFweSoil(on root: SCNNode) {
        if root.childNode(withName: "htFweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFweCloth(on root: SCNNode) {
        if root.childNode(withName: "htFweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFweBase(on root: SCNNode) {
        if root.childNode(withName: "htFweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFweShadow(on root: SCNNode) {
        if root.childNode(withName: "htFweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFweShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFrostGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
