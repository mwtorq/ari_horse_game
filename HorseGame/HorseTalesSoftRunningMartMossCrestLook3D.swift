import SceneKit
import UIKit

/// Soft HT SoftRunningMartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunningMartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVFBlooms(on: root)
        addBVFStems(on: root)
        addBVFLeaves(on: root)
        addBVFBees(on: root)
        addBVFDew(on: root)
        addBVFGrass(on: root)
        addBVFButterfly(on: root)
        addBVFStone(on: root)
        addBVFSoil(on: root)
        addBVFCloth(on: root)
        addBVFBase(on: root)
        addBVFShadow(on: root)
        polishSoftRunningMartMossCrestMaterials(on: root)
    }

    private static func addBVFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunningMartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVFStems(on root: SCNNode) {
        if root.childNode(withName: "htBVFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunningMartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunningMartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVFBees(on root: SCNNode) {
        if root.childNode(withName: "htBVFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunningMartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVFDew(on root: SCNNode) {
        if root.childNode(withName: "htBVFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunningMartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunningMartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunningMartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVFStone(on root: SCNNode) {
        if root.childNode(withName: "htBVFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunningMartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRunningMartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRunningMartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVFBase(on root: SCNNode) {
        if root.childNode(withName: "htBVFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRunningMartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRunningMartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunningMartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
