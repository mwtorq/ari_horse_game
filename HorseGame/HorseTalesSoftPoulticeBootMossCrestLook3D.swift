import SceneKit
import UIKit

/// Soft HT SoftPoulticeBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoulticeBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTIBlooms(on: root)
        addBTIStems(on: root)
        addBTILeaves(on: root)
        addBTIBees(on: root)
        addBTIDew(on: root)
        addBTIGrass(on: root)
        addBTIButterfly(on: root)
        addBTIStone(on: root)
        addBTISoil(on: root)
        addBTICloth(on: root)
        addBTIBase(on: root)
        addBTIShadow(on: root)
        polishSoftPoulticeBootMossCrestMaterials(on: root)
    }

    private static func addBTIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoulticeBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTIStems(on root: SCNNode) {
        if root.childNode(withName: "htBTIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoulticeBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoulticeBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTIBees(on root: SCNNode) {
        if root.childNode(withName: "htBTIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoulticeBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTIDew(on root: SCNNode) {
        if root.childNode(withName: "htBTIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoulticeBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoulticeBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoulticeBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTIStone(on root: SCNNode) {
        if root.childNode(withName: "htBTIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoulticeBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTISoil(on root: SCNNode) {
        if root.childNode(withName: "htBTISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoulticeBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTICloth(on root: SCNNode) {
        if root.childNode(withName: "htBTICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoulticeBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTIBase(on root: SCNNode) {
        if root.childNode(withName: "htBTIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoulticeBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoulticeBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoulticeBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
