import SceneKit
import UIKit

/// Soft HT SoftStCroixEventerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStCroixEventerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHCBlooms(on: root)
        addCHCStems(on: root)
        addCHCLeaves(on: root)
        addCHCBees(on: root)
        addCHCDew(on: root)
        addCHCGrass(on: root)
        addCHCButterfly(on: root)
        addCHCStone(on: root)
        addCHCSoil(on: root)
        addCHCCloth(on: root)
        addCHCBase(on: root)
        addCHCShadow(on: root)
        polishSoftStCroixEventerMossCrestMaterials(on: root)
    }

    private static func addCHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStCroixEventerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHCStems(on root: SCNNode) {
        if root.childNode(withName: "htCHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStCroixEventerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStCroixEventerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHCBees(on root: SCNNode) {
        if root.childNode(withName: "htCHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStCroixEventerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHCDew(on root: SCNNode) {
        if root.childNode(withName: "htCHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStCroixEventerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStCroixEventerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStCroixEventerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHCStone(on root: SCNNode) {
        if root.childNode(withName: "htCHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStCroixEventerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStCroixEventerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStCroixEventerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHCBase(on root: SCNNode) {
        if root.childNode(withName: "htCHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStCroixEventerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStCroixEventerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStCroixEventerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
