import SceneKit
import UIKit

/// Soft HT SoftLatticeGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatticeGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPXBlooms(on: root)
        addAPXStems(on: root)
        addAPXLeaves(on: root)
        addAPXBees(on: root)
        addAPXDew(on: root)
        addAPXGrass(on: root)
        addAPXButterfly(on: root)
        addAPXStone(on: root)
        addAPXSoil(on: root)
        addAPXCloth(on: root)
        addAPXBase(on: root)
        addAPXShadow(on: root)
        polishSoftLatticeGateMossCrestMaterials(on: root)
    }

    private static func addAPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatticeGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPXStems(on root: SCNNode) {
        if root.childNode(withName: "htAPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatticeGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatticeGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPXBees(on root: SCNNode) {
        if root.childNode(withName: "htAPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatticeGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPXDew(on root: SCNNode) {
        if root.childNode(withName: "htAPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatticeGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatticeGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatticeGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPXStone(on root: SCNNode) {
        if root.childNode(withName: "htAPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatticeGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLatticeGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLatticeGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPXBase(on root: SCNNode) {
        if root.childNode(withName: "htAPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLatticeGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLatticeGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatticeGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
