import SceneKit
import UIKit

/// Soft HT SoftHorseshoeNailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseshoeNailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEiaBlooms(on: root)
        addEiaStems(on: root)
        addEiaLeaves(on: root)
        addEiaBees(on: root)
        addEiaDew(on: root)
        addEiaGrass(on: root)
        addEiaButterfly(on: root)
        addEiaStone(on: root)
        addEiaSoil(on: root)
        addEiaCloth(on: root)
        addEiaBase(on: root)
        addEiaShadow(on: root)
        polishSoftHorseshoeNailMossCrestMaterials(on: root)
    }

    private static func addEiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseshoeNailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiaStems(on root: SCNNode) {
        if root.childNode(withName: "htEiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseshoeNailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseshoeNailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEiaBees(on root: SCNNode) {
        if root.childNode(withName: "htEiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseshoeNailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiaDew(on root: SCNNode) {
        if root.childNode(withName: "htEiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseshoeNailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htEiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseshoeNailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseshoeNailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEiaStone(on root: SCNNode) {
        if root.childNode(withName: "htEiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseshoeNailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htEiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeNailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htEiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeNailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiaBase(on root: SCNNode) {
        if root.childNode(withName: "htEiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeNailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htEiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEiaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseshoeNailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseshoeNailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
