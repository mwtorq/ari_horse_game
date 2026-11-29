import SceneKit
import UIKit

/// Soft HT SoftLabradoriteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLabradoriteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMiaBlooms(on: root)
        addMiaStems(on: root)
        addMiaLeaves(on: root)
        addMiaBees(on: root)
        addMiaDew(on: root)
        addMiaGrass(on: root)
        addMiaButterfly(on: root)
        addMiaStone(on: root)
        addMiaSoil(on: root)
        addMiaCloth(on: root)
        addMiaBase(on: root)
        addMiaShadow(on: root)
        polishSoftLabradoriteMossCrestMaterials(on: root)
    }

    private static func addMiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLabradoriteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiaStems(on root: SCNNode) {
        if root.childNode(withName: "htMiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLabradoriteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLabradoriteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMiaBees(on root: SCNNode) {
        if root.childNode(withName: "htMiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLabradoriteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiaDew(on root: SCNNode) {
        if root.childNode(withName: "htMiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLabradoriteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLabradoriteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLabradoriteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMiaStone(on root: SCNNode) {
        if root.childNode(withName: "htMiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLabradoriteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLabradoriteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLabradoriteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiaBase(on root: SCNNode) {
        if root.childNode(withName: "htMiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLabradoriteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMiaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLabradoriteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLabradoriteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
