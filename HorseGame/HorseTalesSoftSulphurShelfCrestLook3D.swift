import SceneKit
import UIKit

/// Soft HT SoftSulphurShelfCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSulphurShelfCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGuuBlooms(on: root)
        addGuuStems(on: root)
        addGuuLeaves(on: root)
        addGuuBees(on: root)
        addGuuDew(on: root)
        addGuuGrass(on: root)
        addGuuButterfly(on: root)
        addGuuStone(on: root)
        addGuuSoil(on: root)
        addGuuCloth(on: root)
        addGuuBase(on: root)
        addGuuShadow(on: root)
        polishSoftSulphurShelfCrestMaterials(on: root)
    }

    private static func addGuuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGuuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSulphurShelfCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGuuStems(on root: SCNNode) {
        if root.childNode(withName: "htGuuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSulphurShelfCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGuuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGuuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSulphurShelfCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGuuBees(on root: SCNNode) {
        if root.childNode(withName: "htGuuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSulphurShelfCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGuuDew(on root: SCNNode) {
        if root.childNode(withName: "htGuuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSulphurShelfCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGuuGrass(on root: SCNNode) {
        if root.childNode(withName: "htGuuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSulphurShelfCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGuuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGuuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSulphurShelfCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGuuStone(on root: SCNNode) {
        if root.childNode(withName: "htGuuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSulphurShelfCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGuuSoil(on root: SCNNode) {
        if root.childNode(withName: "htGuuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSulphurShelfCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGuuCloth(on root: SCNNode) {
        if root.childNode(withName: "htGuuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSulphurShelfCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGuuBase(on root: SCNNode) {
        if root.childNode(withName: "htGuuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSulphurShelfCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGuuShadow(on root: SCNNode) {
        if root.childNode(withName: "htGuuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGuuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSulphurShelfCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSulphurShelfCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
