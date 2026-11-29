import SceneKit
import UIKit

/// Soft HT SoftStovePipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStovePipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWqeBlooms(on: root)
        addWqeStems(on: root)
        addWqeLeaves(on: root)
        addWqeBees(on: root)
        addWqeDew(on: root)
        addWqeGrass(on: root)
        addWqeButterfly(on: root)
        addWqeStone(on: root)
        addWqeSoil(on: root)
        addWqeCloth(on: root)
        addWqeBase(on: root)
        addWqeShadow(on: root)
        polishSoftStovePipeMossCrestMaterials(on: root)
    }

    private static func addWqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStovePipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqeStems(on root: SCNNode) {
        if root.childNode(withName: "htWqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStovePipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStovePipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWqeBees(on root: SCNNode) {
        if root.childNode(withName: "htWqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStovePipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqeDew(on root: SCNNode) {
        if root.childNode(withName: "htWqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStovePipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htWqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStovePipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStovePipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWqeStone(on root: SCNNode) {
        if root.childNode(withName: "htWqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStovePipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htWqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStovePipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htWqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStovePipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqeBase(on root: SCNNode) {
        if root.childNode(withName: "htWqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStovePipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htWqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWqeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStovePipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStovePipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
