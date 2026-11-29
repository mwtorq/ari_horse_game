import SceneKit
import UIKit

/// Soft HT SoftGrilleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrilleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERYBlooms(on: root)
        addERYStems(on: root)
        addERYLeaves(on: root)
        addERYBees(on: root)
        addERYDew(on: root)
        addERYGrass(on: root)
        addERYButterfly(on: root)
        addERYStone(on: root)
        addERYSoil(on: root)
        addERYCloth(on: root)
        addERYBase(on: root)
        addERYShadow(on: root)
        polishSoftGrilleBagMossCrestMaterials(on: root)
    }

    private static func addERYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrilleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERYStems(on root: SCNNode) {
        if root.childNode(withName: "htERYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrilleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrilleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERYBees(on root: SCNNode) {
        if root.childNode(withName: "htERYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrilleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERYDew(on root: SCNNode) {
        if root.childNode(withName: "htERYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrilleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERYGrass(on root: SCNNode) {
        if root.childNode(withName: "htERYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrilleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrilleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERYStone(on root: SCNNode) {
        if root.childNode(withName: "htERYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrilleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERYSoil(on root: SCNNode) {
        if root.childNode(withName: "htERYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrilleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERYCloth(on root: SCNNode) {
        if root.childNode(withName: "htERYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrilleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERYBase(on root: SCNNode) {
        if root.childNode(withName: "htERYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrilleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERYShadow(on root: SCNNode) {
        if root.childNode(withName: "htERYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrilleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrilleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
