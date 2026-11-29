import SceneKit
import UIKit

/// Soft HT SoftTrackSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrackSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDLBlooms(on: root)
        addDDLStems(on: root)
        addDDLLeaves(on: root)
        addDDLBees(on: root)
        addDDLDew(on: root)
        addDDLGrass(on: root)
        addDDLButterfly(on: root)
        addDDLStone(on: root)
        addDDLSoil(on: root)
        addDDLCloth(on: root)
        addDDLBase(on: root)
        addDDLShadow(on: root)
        polishSoftTrackSawMossCrestMaterials(on: root)
    }

    private static func addDDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrackSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDLStems(on root: SCNNode) {
        if root.childNode(withName: "htDDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrackSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrackSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDLBees(on root: SCNNode) {
        if root.childNode(withName: "htDDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrackSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDLDew(on root: SCNNode) {
        if root.childNode(withName: "htDDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrackSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrackSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrackSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDLStone(on root: SCNNode) {
        if root.childNode(withName: "htDDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrackSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrackSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrackSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDLBase(on root: SCNNode) {
        if root.childNode(withName: "htDDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrackSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDLShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTrackSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrackSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
