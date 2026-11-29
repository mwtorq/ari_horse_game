import SceneKit
import UIKit

/// Soft HT SoftContactCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftContactCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTMBlooms(on: root)
        addCTMStems(on: root)
        addCTMLeaves(on: root)
        addCTMBees(on: root)
        addCTMDew(on: root)
        addCTMGrass(on: root)
        addCTMButterfly(on: root)
        addCTMStone(on: root)
        addCTMSoil(on: root)
        addCTMCloth(on: root)
        addCTMBase(on: root)
        addCTMShadow(on: root)
        polishSoftContactCleanerMossCrestMaterials(on: root)
    }

    private static func addCTMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softContactCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTMStems(on root: SCNNode) {
        if root.childNode(withName: "htCTMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softContactCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softContactCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTMBees(on root: SCNNode) {
        if root.childNode(withName: "htCTMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softContactCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTMDew(on root: SCNNode) {
        if root.childNode(withName: "htCTMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softContactCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softContactCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softContactCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTMStone(on root: SCNNode) {
        if root.childNode(withName: "htCTMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softContactCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContactCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContactCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTMBase(on root: SCNNode) {
        if root.childNode(withName: "htCTMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContactCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softContactCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftContactCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
