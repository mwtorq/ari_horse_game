import SceneKit
import UIKit

/// Soft HT SoftFarrierStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFiaBlooms(on: root)
        addFiaStems(on: root)
        addFiaLeaves(on: root)
        addFiaBees(on: root)
        addFiaDew(on: root)
        addFiaGrass(on: root)
        addFiaButterfly(on: root)
        addFiaStone(on: root)
        addFiaSoil(on: root)
        addFiaCloth(on: root)
        addFiaBase(on: root)
        addFiaShadow(on: root)
        polishSoftFarrierStandMossCrestMaterials(on: root)
    }

    private static func addFiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiaStems(on root: SCNNode) {
        if root.childNode(withName: "htFiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFiaBees(on root: SCNNode) {
        if root.childNode(withName: "htFiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiaDew(on root: SCNNode) {
        if root.childNode(withName: "htFiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htFiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFiaStone(on root: SCNNode) {
        if root.childNode(withName: "htFiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htFiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htFiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiaBase(on root: SCNNode) {
        if root.childNode(withName: "htFiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htFiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFiaShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
