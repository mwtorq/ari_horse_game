import SceneKit
import UIKit

/// Soft HT SoftCupLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCuqBlooms(on: root)
        addCuqStems(on: root)
        addCuqLeaves(on: root)
        addCuqBees(on: root)
        addCuqDew(on: root)
        addCuqGrass(on: root)
        addCuqButterfly(on: root)
        addCuqStone(on: root)
        addCuqSoil(on: root)
        addCuqCloth(on: root)
        addCuqBase(on: root)
        addCuqShadow(on: root)
        polishSoftCupLichenCrestMaterials(on: root)
    }

    private static func addCuqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCuqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuqStems(on root: SCNNode) {
        if root.childNode(withName: "htCuqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCuqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCuqBees(on root: SCNNode) {
        if root.childNode(withName: "htCuqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuqDew(on root: SCNNode) {
        if root.childNode(withName: "htCuqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCuqGrass(on root: SCNNode) {
        if root.childNode(withName: "htCuqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCuqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCuqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuqStone(on root: SCNNode) {
        if root.childNode(withName: "htCuqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuqSoil(on root: SCNNode) {
        if root.childNode(withName: "htCuqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuqCloth(on root: SCNNode) {
        if root.childNode(withName: "htCuqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuqBase(on root: SCNNode) {
        if root.childNode(withName: "htCuqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuqShadow(on root: SCNNode) {
        if root.childNode(withName: "htCuqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
