import SceneKit
import UIKit

/// Soft HT SoftEdamamePodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdamamePodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACFBlooms(on: root)
        addACFStems(on: root)
        addACFLeaves(on: root)
        addACFBees(on: root)
        addACFDew(on: root)
        addACFGrass(on: root)
        addACFButterfly(on: root)
        addACFStone(on: root)
        addACFSoil(on: root)
        addACFCloth(on: root)
        addACFBase(on: root)
        addACFShadow(on: root)
        polishSoftEdamamePodMossCrestMaterials(on: root)
    }

    private static func addACFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdamamePodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACFStems(on root: SCNNode) {
        if root.childNode(withName: "htACFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdamamePodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdamamePodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACFBees(on root: SCNNode) {
        if root.childNode(withName: "htACFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdamamePodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACFDew(on root: SCNNode) {
        if root.childNode(withName: "htACFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdamamePodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACFGrass(on root: SCNNode) {
        if root.childNode(withName: "htACFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdamamePodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdamamePodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACFStone(on root: SCNNode) {
        if root.childNode(withName: "htACFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdamamePodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACFSoil(on root: SCNNode) {
        if root.childNode(withName: "htACFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdamamePodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACFCloth(on root: SCNNode) {
        if root.childNode(withName: "htACFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdamamePodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACFBase(on root: SCNNode) {
        if root.childNode(withName: "htACFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdamamePodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACFShadow(on root: SCNNode) {
        if root.childNode(withName: "htACFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEdamamePodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdamamePodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
