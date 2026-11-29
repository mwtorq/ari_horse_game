import SceneKit
import UIKit

/// Soft HT SoftYarnBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarnBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSPBlooms(on: root)
        addFSPStems(on: root)
        addFSPLeaves(on: root)
        addFSPBees(on: root)
        addFSPDew(on: root)
        addFSPGrass(on: root)
        addFSPButterfly(on: root)
        addFSPStone(on: root)
        addFSPSoil(on: root)
        addFSPCloth(on: root)
        addFSPBase(on: root)
        addFSPShadow(on: root)
        polishSoftYarnBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarnBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSPStems(on root: SCNNode) {
        if root.childNode(withName: "htFSPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarnBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarnBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSPBees(on root: SCNNode) {
        if root.childNode(withName: "htFSPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarnBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSPDew(on root: SCNNode) {
        if root.childNode(withName: "htFSPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarnBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarnBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarnBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSPStone(on root: SCNNode) {
        if root.childNode(withName: "htFSPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarnBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softYarnBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softYarnBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSPBase(on root: SCNNode) {
        if root.childNode(withName: "htFSPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softYarnBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softYarnBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarnBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
