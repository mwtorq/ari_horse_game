import SceneKit
import UIKit

/// Soft HT SoftDestroyingAngelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDestroyingAngelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQooBlooms(on: root)
        addQooStems(on: root)
        addQooLeaves(on: root)
        addQooBees(on: root)
        addQooDew(on: root)
        addQooGrass(on: root)
        addQooButterfly(on: root)
        addQooStone(on: root)
        addQooSoil(on: root)
        addQooCloth(on: root)
        addQooBase(on: root)
        addQooShadow(on: root)
        polishSoftDestroyingAngelCrestMaterials(on: root)
    }

    private static func addQooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDestroyingAngelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQooStems(on root: SCNNode) {
        if root.childNode(withName: "htQooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDestroyingAngelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDestroyingAngelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQooBees(on root: SCNNode) {
        if root.childNode(withName: "htQooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDestroyingAngelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQooDew(on root: SCNNode) {
        if root.childNode(withName: "htQooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDestroyingAngelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQooGrass(on root: SCNNode) {
        if root.childNode(withName: "htQooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDestroyingAngelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDestroyingAngelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQooStone(on root: SCNNode) {
        if root.childNode(withName: "htQooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDestroyingAngelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQooSoil(on root: SCNNode) {
        if root.childNode(withName: "htQooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDestroyingAngelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQooCloth(on root: SCNNode) {
        if root.childNode(withName: "htQooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDestroyingAngelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQooBase(on root: SCNNode) {
        if root.childNode(withName: "htQooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDestroyingAngelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQooShadow(on root: SCNNode) {
        if root.childNode(withName: "htQooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQooShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDestroyingAngelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDestroyingAngelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
