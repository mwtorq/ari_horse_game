import SceneKit
import UIKit

/// Soft HT SoftShoePolishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoePolishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZMBlooms(on: root)
        addDZMStems(on: root)
        addDZMLeaves(on: root)
        addDZMBees(on: root)
        addDZMDew(on: root)
        addDZMGrass(on: root)
        addDZMButterfly(on: root)
        addDZMStone(on: root)
        addDZMSoil(on: root)
        addDZMCloth(on: root)
        addDZMBase(on: root)
        addDZMShadow(on: root)
        polishSoftShoePolishMossCrestMaterials(on: root)
    }

    private static func addDZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoePolishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZMStems(on root: SCNNode) {
        if root.childNode(withName: "htDZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoePolishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoePolishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZMBees(on root: SCNNode) {
        if root.childNode(withName: "htDZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoePolishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZMDew(on root: SCNNode) {
        if root.childNode(withName: "htDZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoePolishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoePolishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoePolishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZMStone(on root: SCNNode) {
        if root.childNode(withName: "htDZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoePolishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoePolishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoePolishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZMBase(on root: SCNNode) {
        if root.childNode(withName: "htDZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoePolishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoePolishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoePolishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
