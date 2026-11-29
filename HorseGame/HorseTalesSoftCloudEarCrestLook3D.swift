import SceneKit
import UIKit

/// Soft HT SoftCloudEarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloudEarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCljBlooms(on: root)
        addCljStems(on: root)
        addCljLeaves(on: root)
        addCljBees(on: root)
        addCljDew(on: root)
        addCljGrass(on: root)
        addCljButterfly(on: root)
        addCljStone(on: root)
        addCljSoil(on: root)
        addCljCloth(on: root)
        addCljBase(on: root)
        addCljShadow(on: root)
        polishSoftCloudEarCrestMaterials(on: root)
    }

    private static func addCljBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCljBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloudEarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCljStems(on root: SCNNode) {
        if root.childNode(withName: "htCljStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloudEarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCljLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCljLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloudEarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCljBees(on root: SCNNode) {
        if root.childNode(withName: "htCljBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloudEarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCljDew(on root: SCNNode) {
        if root.childNode(withName: "htCljDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloudEarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCljGrass(on root: SCNNode) {
        if root.childNode(withName: "htCljGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloudEarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCljButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCljButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloudEarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCljStone(on root: SCNNode) {
        if root.childNode(withName: "htCljStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloudEarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCljSoil(on root: SCNNode) {
        if root.childNode(withName: "htCljSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCloudEarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCljCloth(on root: SCNNode) {
        if root.childNode(withName: "htCljCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCloudEarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCljBase(on root: SCNNode) {
        if root.childNode(withName: "htCljBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCloudEarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCljShadow(on root: SCNNode) {
        if root.childNode(withName: "htCljShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCljShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCloudEarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloudEarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
