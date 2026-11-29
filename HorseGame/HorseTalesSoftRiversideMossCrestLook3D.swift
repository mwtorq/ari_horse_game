import SceneKit
import UIKit

/// Soft HT SoftRiversideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiversideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLpiBlooms(on: root)
        addLpiStems(on: root)
        addLpiLeaves(on: root)
        addLpiBees(on: root)
        addLpiDew(on: root)
        addLpiGrass(on: root)
        addLpiButterfly(on: root)
        addLpiStone(on: root)
        addLpiSoil(on: root)
        addLpiCloth(on: root)
        addLpiBase(on: root)
        addLpiShadow(on: root)
        polishSoftRiversideMossCrestMaterials(on: root)
    }

    private static func addLpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiversideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpiStems(on root: SCNNode) {
        if root.childNode(withName: "htLpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiversideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiversideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLpiBees(on root: SCNNode) {
        if root.childNode(withName: "htLpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiversideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpiDew(on root: SCNNode) {
        if root.childNode(withName: "htLpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiversideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiversideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiversideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLpiStone(on root: SCNNode) {
        if root.childNode(withName: "htLpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiversideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiversideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiversideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpiBase(on root: SCNNode) {
        if root.childNode(withName: "htLpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiversideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRiversideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiversideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
