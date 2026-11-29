import SceneKit
import UIKit

/// Soft HT SoftPourSpoutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPourSpoutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIFBlooms(on: root)
        addDIFStems(on: root)
        addDIFLeaves(on: root)
        addDIFBees(on: root)
        addDIFDew(on: root)
        addDIFGrass(on: root)
        addDIFButterfly(on: root)
        addDIFStone(on: root)
        addDIFSoil(on: root)
        addDIFCloth(on: root)
        addDIFBase(on: root)
        addDIFShadow(on: root)
        polishSoftPourSpoutMossCrestMaterials(on: root)
    }

    private static func addDIFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPourSpoutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIFStems(on root: SCNNode) {
        if root.childNode(withName: "htDIFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPourSpoutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPourSpoutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIFBees(on root: SCNNode) {
        if root.childNode(withName: "htDIFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPourSpoutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIFDew(on root: SCNNode) {
        if root.childNode(withName: "htDIFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPourSpoutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPourSpoutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPourSpoutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIFStone(on root: SCNNode) {
        if root.childNode(withName: "htDIFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPourSpoutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPourSpoutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPourSpoutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIFBase(on root: SCNNode) {
        if root.childNode(withName: "htDIFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPourSpoutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIFShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPourSpoutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPourSpoutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
