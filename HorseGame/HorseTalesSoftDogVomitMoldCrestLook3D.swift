import SceneKit
import UIKit

/// Soft HT SoftDogVomitMoldCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogVomitMoldCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMpwBlooms(on: root)
        addMpwStems(on: root)
        addMpwLeaves(on: root)
        addMpwBees(on: root)
        addMpwDew(on: root)
        addMpwGrass(on: root)
        addMpwButterfly(on: root)
        addMpwStone(on: root)
        addMpwSoil(on: root)
        addMpwCloth(on: root)
        addMpwBase(on: root)
        addMpwShadow(on: root)
        polishSoftDogVomitMoldCrestMaterials(on: root)
    }

    private static func addMpwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMpwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogVomitMoldCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpwStems(on root: SCNNode) {
        if root.childNode(withName: "htMpwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogVomitMoldCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMpwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogVomitMoldCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMpwBees(on root: SCNNode) {
        if root.childNode(withName: "htMpwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogVomitMoldCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpwDew(on root: SCNNode) {
        if root.childNode(withName: "htMpwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogVomitMoldCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMpwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMpwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogVomitMoldCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMpwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMpwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogVomitMoldCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpwStone(on root: SCNNode) {
        if root.childNode(withName: "htMpwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogVomitMoldCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMpwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogVomitMoldCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMpwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogVomitMoldCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpwBase(on root: SCNNode) {
        if root.childNode(withName: "htMpwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogVomitMoldCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMpwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDogVomitMoldCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogVomitMoldCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
