import SceneKit
import UIKit

/// Soft HT SoftStableOzoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableOzoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSSBlooms(on: root)
        addGSSStems(on: root)
        addGSSLeaves(on: root)
        addGSSBees(on: root)
        addGSSDew(on: root)
        addGSSGrass(on: root)
        addGSSButterfly(on: root)
        addGSSStone(on: root)
        addGSSSoil(on: root)
        addGSSCloth(on: root)
        addGSSBase(on: root)
        addGSSShadow(on: root)
        polishSoftStableOzoneMossCrestMaterials(on: root)
    }

    private static func addGSSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableOzoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSSStems(on root: SCNNode) {
        if root.childNode(withName: "htGSSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableOzoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableOzoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSSBees(on root: SCNNode) {
        if root.childNode(withName: "htGSSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableOzoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSSDew(on root: SCNNode) {
        if root.childNode(withName: "htGSSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableOzoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableOzoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableOzoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSSStone(on root: SCNNode) {
        if root.childNode(withName: "htGSSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableOzoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOzoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOzoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSSBase(on root: SCNNode) {
        if root.childNode(withName: "htGSSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOzoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStableOzoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableOzoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
