import SceneKit
import UIKit

/// Soft HT SoftStallGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUOBlooms(on: root)
        addAUOStems(on: root)
        addAUOLeaves(on: root)
        addAUOBees(on: root)
        addAUODew(on: root)
        addAUOGrass(on: root)
        addAUOButterfly(on: root)
        addAUOStone(on: root)
        addAUOSoil(on: root)
        addAUOCloth(on: root)
        addAUOBase(on: root)
        addAUOShadow(on: root)
        polishSoftStallGuardMossCrestMaterials(on: root)
    }

    private static func addAUOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUOStems(on root: SCNNode) {
        if root.childNode(withName: "htAUOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUOBees(on root: SCNNode) {
        if root.childNode(withName: "htAUOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUODew(on root: SCNNode) {
        if root.childNode(withName: "htAUODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUOStone(on root: SCNNode) {
        if root.childNode(withName: "htAUOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUOBase(on root: SCNNode) {
        if root.childNode(withName: "htAUOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStallGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
