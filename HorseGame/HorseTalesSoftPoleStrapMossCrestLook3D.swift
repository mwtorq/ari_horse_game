import SceneKit
import UIKit

/// Soft HT SoftPoleStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWFBlooms(on: root)
        addBWFStems(on: root)
        addBWFLeaves(on: root)
        addBWFBees(on: root)
        addBWFDew(on: root)
        addBWFGrass(on: root)
        addBWFButterfly(on: root)
        addBWFStone(on: root)
        addBWFSoil(on: root)
        addBWFCloth(on: root)
        addBWFBase(on: root)
        addBWFShadow(on: root)
        polishSoftPoleStrapMossCrestMaterials(on: root)
    }

    private static func addBWFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWFStems(on root: SCNNode) {
        if root.childNode(withName: "htBWFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWFBees(on root: SCNNode) {
        if root.childNode(withName: "htBWFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWFDew(on root: SCNNode) {
        if root.childNode(withName: "htBWFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWFStone(on root: SCNNode) {
        if root.childNode(withName: "htBWFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoleStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoleStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWFBase(on root: SCNNode) {
        if root.childNode(withName: "htBWFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoleStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPoleStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
