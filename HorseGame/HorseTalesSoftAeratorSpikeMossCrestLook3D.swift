import SceneKit
import UIKit

/// Soft HT SoftAeratorSpikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAeratorSpikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOYBlooms(on: root)
        addDOYStems(on: root)
        addDOYLeaves(on: root)
        addDOYBees(on: root)
        addDOYDew(on: root)
        addDOYGrass(on: root)
        addDOYButterfly(on: root)
        addDOYStone(on: root)
        addDOYSoil(on: root)
        addDOYCloth(on: root)
        addDOYBase(on: root)
        addDOYShadow(on: root)
        polishSoftAeratorSpikeMossCrestMaterials(on: root)
    }

    private static func addDOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAeratorSpikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOYStems(on root: SCNNode) {
        if root.childNode(withName: "htDOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAeratorSpikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAeratorSpikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOYBees(on root: SCNNode) {
        if root.childNode(withName: "htDOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAeratorSpikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOYDew(on root: SCNNode) {
        if root.childNode(withName: "htDOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAeratorSpikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAeratorSpikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAeratorSpikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOYStone(on root: SCNNode) {
        if root.childNode(withName: "htDOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAeratorSpikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAeratorSpikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAeratorSpikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOYBase(on root: SCNNode) {
        if root.childNode(withName: "htDOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAeratorSpikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAeratorSpikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAeratorSpikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
