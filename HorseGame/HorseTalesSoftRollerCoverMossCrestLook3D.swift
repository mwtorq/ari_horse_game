import SceneKit
import UIKit

/// Soft HT SoftRollerCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollerCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHLBlooms(on: root)
        addDHLStems(on: root)
        addDHLLeaves(on: root)
        addDHLBees(on: root)
        addDHLDew(on: root)
        addDHLGrass(on: root)
        addDHLButterfly(on: root)
        addDHLStone(on: root)
        addDHLSoil(on: root)
        addDHLCloth(on: root)
        addDHLBase(on: root)
        addDHLShadow(on: root)
        polishSoftRollerCoverMossCrestMaterials(on: root)
    }

    private static func addDHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollerCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHLStems(on root: SCNNode) {
        if root.childNode(withName: "htDHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollerCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollerCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHLBees(on root: SCNNode) {
        if root.childNode(withName: "htDHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollerCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHLDew(on root: SCNNode) {
        if root.childNode(withName: "htDHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollerCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollerCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollerCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHLStone(on root: SCNNode) {
        if root.childNode(withName: "htDHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollerCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHLBase(on root: SCNNode) {
        if root.childNode(withName: "htDHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollerCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollerCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
