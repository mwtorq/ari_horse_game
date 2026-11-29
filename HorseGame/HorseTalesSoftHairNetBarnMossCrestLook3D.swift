import SceneKit
import UIKit

/// Soft HT SoftHairNetBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairNetBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLFBlooms(on: root)
        addFLFStems(on: root)
        addFLFLeaves(on: root)
        addFLFBees(on: root)
        addFLFDew(on: root)
        addFLFGrass(on: root)
        addFLFButterfly(on: root)
        addFLFStone(on: root)
        addFLFSoil(on: root)
        addFLFCloth(on: root)
        addFLFBase(on: root)
        addFLFShadow(on: root)
        polishSoftHairNetBarnMossCrestMaterials(on: root)
    }

    private static func addFLFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairNetBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLFStems(on root: SCNNode) {
        if root.childNode(withName: "htFLFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairNetBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairNetBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLFBees(on root: SCNNode) {
        if root.childNode(withName: "htFLFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairNetBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLFDew(on root: SCNNode) {
        if root.childNode(withName: "htFLFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairNetBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairNetBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairNetBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLFStone(on root: SCNNode) {
        if root.childNode(withName: "htFLFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairNetBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairNetBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairNetBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLFBase(on root: SCNNode) {
        if root.childNode(withName: "htFLFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairNetBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHairNetBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairNetBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
