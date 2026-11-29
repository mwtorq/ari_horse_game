import SceneKit
import UIKit

/// Soft HT SoftIsolationStallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIsolationStallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAIBlooms(on: root)
        addBAIStems(on: root)
        addBAILeaves(on: root)
        addBAIBees(on: root)
        addBAIDew(on: root)
        addBAIGrass(on: root)
        addBAIButterfly(on: root)
        addBAIStone(on: root)
        addBAISoil(on: root)
        addBAICloth(on: root)
        addBAIBase(on: root)
        addBAIShadow(on: root)
        polishSoftIsolationStallMossCrestMaterials(on: root)
    }

    private static func addBAIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softIsolationStallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAIStems(on root: SCNNode) {
        if root.childNode(withName: "htBAIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softIsolationStallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softIsolationStallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAIBees(on root: SCNNode) {
        if root.childNode(withName: "htBAIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softIsolationStallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAIDew(on root: SCNNode) {
        if root.childNode(withName: "htBAIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softIsolationStallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softIsolationStallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softIsolationStallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAIStone(on root: SCNNode) {
        if root.childNode(withName: "htBAIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softIsolationStallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAISoil(on root: SCNNode) {
        if root.childNode(withName: "htBAISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsolationStallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAICloth(on root: SCNNode) {
        if root.childNode(withName: "htBAICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsolationStallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAIBase(on root: SCNNode) {
        if root.childNode(withName: "htBAIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsolationStallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softIsolationStallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIsolationStallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
