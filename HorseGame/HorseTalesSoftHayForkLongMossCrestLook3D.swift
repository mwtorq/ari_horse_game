import SceneKit
import UIKit

/// Soft HT SoftHayForkLongMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayForkLongMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLYBlooms(on: root)
        addDLYStems(on: root)
        addDLYLeaves(on: root)
        addDLYBees(on: root)
        addDLYDew(on: root)
        addDLYGrass(on: root)
        addDLYButterfly(on: root)
        addDLYStone(on: root)
        addDLYSoil(on: root)
        addDLYCloth(on: root)
        addDLYBase(on: root)
        addDLYShadow(on: root)
        polishSoftHayForkLongMossCrestMaterials(on: root)
    }

    private static func addDLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayForkLongMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLYStems(on root: SCNNode) {
        if root.childNode(withName: "htDLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayForkLongMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayForkLongMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLYBees(on root: SCNNode) {
        if root.childNode(withName: "htDLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayForkLongMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLYDew(on root: SCNNode) {
        if root.childNode(withName: "htDLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayForkLongMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayForkLongMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayForkLongMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLYStone(on root: SCNNode) {
        if root.childNode(withName: "htDLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayForkLongMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayForkLongMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayForkLongMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLYBase(on root: SCNNode) {
        if root.childNode(withName: "htDLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayForkLongMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLYShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHayForkLongMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayForkLongMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
