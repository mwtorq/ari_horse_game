import SceneKit
import UIKit

/// Soft HT SoftSpiralDowncutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpiralDowncutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFDBlooms(on: root)
        addDFDStems(on: root)
        addDFDLeaves(on: root)
        addDFDBees(on: root)
        addDFDDew(on: root)
        addDFDGrass(on: root)
        addDFDButterfly(on: root)
        addDFDStone(on: root)
        addDFDSoil(on: root)
        addDFDCloth(on: root)
        addDFDBase(on: root)
        addDFDShadow(on: root)
        polishSoftSpiralDowncutMossCrestMaterials(on: root)
    }

    private static func addDFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpiralDowncutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFDStems(on root: SCNNode) {
        if root.childNode(withName: "htDFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpiralDowncutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpiralDowncutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFDBees(on root: SCNNode) {
        if root.childNode(withName: "htDFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpiralDowncutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFDDew(on root: SCNNode) {
        if root.childNode(withName: "htDFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpiralDowncutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpiralDowncutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpiralDowncutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFDStone(on root: SCNNode) {
        if root.childNode(withName: "htDFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpiralDowncutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpiralDowncutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpiralDowncutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFDBase(on root: SCNNode) {
        if root.childNode(withName: "htDFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpiralDowncutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpiralDowncutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpiralDowncutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
