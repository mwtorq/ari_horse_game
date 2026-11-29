import SceneKit
import UIKit

/// Soft HT SoftWireFenceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireFenceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOCBlooms(on: root)
        addCOCStems(on: root)
        addCOCLeaves(on: root)
        addCOCBees(on: root)
        addCOCDew(on: root)
        addCOCGrass(on: root)
        addCOCButterfly(on: root)
        addCOCStone(on: root)
        addCOCSoil(on: root)
        addCOCCloth(on: root)
        addCOCBase(on: root)
        addCOCShadow(on: root)
        polishSoftWireFenceMossCrestMaterials(on: root)
    }

    private static func addCOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireFenceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOCStems(on root: SCNNode) {
        if root.childNode(withName: "htCOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireFenceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireFenceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOCBees(on root: SCNNode) {
        if root.childNode(withName: "htCOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireFenceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOCDew(on root: SCNNode) {
        if root.childNode(withName: "htCOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireFenceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireFenceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireFenceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOCStone(on root: SCNNode) {
        if root.childNode(withName: "htCOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireFenceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireFenceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireFenceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOCBase(on root: SCNNode) {
        if root.childNode(withName: "htCOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireFenceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWireFenceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireFenceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
