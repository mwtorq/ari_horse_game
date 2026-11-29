import SceneKit
import UIKit

/// Soft HT SoftQuiltedRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltedRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTSBlooms(on: root)
        addBTSStems(on: root)
        addBTSLeaves(on: root)
        addBTSBees(on: root)
        addBTSDew(on: root)
        addBTSGrass(on: root)
        addBTSButterfly(on: root)
        addBTSStone(on: root)
        addBTSSoil(on: root)
        addBTSCloth(on: root)
        addBTSBase(on: root)
        addBTSShadow(on: root)
        polishSoftQuiltedRugMossCrestMaterials(on: root)
    }

    private static func addBTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltedRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTSStems(on root: SCNNode) {
        if root.childNode(withName: "htBTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltedRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltedRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTSBees(on root: SCNNode) {
        if root.childNode(withName: "htBTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltedRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTSDew(on root: SCNNode) {
        if root.childNode(withName: "htBTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltedRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltedRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltedRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTSStone(on root: SCNNode) {
        if root.childNode(withName: "htBTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltedRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltedRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltedRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTSBase(on root: SCNNode) {
        if root.childNode(withName: "htBTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltedRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltedRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltedRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
