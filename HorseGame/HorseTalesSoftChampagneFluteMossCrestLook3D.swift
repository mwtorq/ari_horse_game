import SceneKit
import UIKit

/// Soft HT SoftChampagneFluteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampagneFluteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVYBlooms(on: root)
        addDVYStems(on: root)
        addDVYLeaves(on: root)
        addDVYBees(on: root)
        addDVYDew(on: root)
        addDVYGrass(on: root)
        addDVYButterfly(on: root)
        addDVYStone(on: root)
        addDVYSoil(on: root)
        addDVYCloth(on: root)
        addDVYBase(on: root)
        addDVYShadow(on: root)
        polishSoftChampagneFluteMossCrestMaterials(on: root)
    }

    private static func addDVYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampagneFluteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVYStems(on root: SCNNode) {
        if root.childNode(withName: "htDVYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampagneFluteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampagneFluteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVYBees(on root: SCNNode) {
        if root.childNode(withName: "htDVYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampagneFluteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVYDew(on root: SCNNode) {
        if root.childNode(withName: "htDVYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampagneFluteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampagneFluteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampagneFluteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVYStone(on root: SCNNode) {
        if root.childNode(withName: "htDVYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampagneFluteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampagneFluteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampagneFluteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVYBase(on root: SCNNode) {
        if root.childNode(withName: "htDVYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampagneFluteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampagneFluteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampagneFluteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
