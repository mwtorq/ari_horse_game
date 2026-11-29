import SceneKit
import UIKit

/// Soft HT SoftLaceClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaceClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSnbBlooms(on: root)
        addSnbStems(on: root)
        addSnbLeaves(on: root)
        addSnbBees(on: root)
        addSnbDew(on: root)
        addSnbGrass(on: root)
        addSnbButterfly(on: root)
        addSnbStone(on: root)
        addSnbSoil(on: root)
        addSnbCloth(on: root)
        addSnbBase(on: root)
        addSnbShadow(on: root)
        polishSoftLaceClothMossCrestMaterials(on: root)
    }

    private static func addSnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaceClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnbStems(on root: SCNNode) {
        if root.childNode(withName: "htSnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaceClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaceClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnbBees(on root: SCNNode) {
        if root.childNode(withName: "htSnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaceClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnbDew(on root: SCNNode) {
        if root.childNode(withName: "htSnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaceClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaceClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaceClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnbStone(on root: SCNNode) {
        if root.childNode(withName: "htSnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaceClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaceClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaceClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnbBase(on root: SCNNode) {
        if root.childNode(withName: "htSnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaceClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnbShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaceClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaceClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
