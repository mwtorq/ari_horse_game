import SceneKit
import UIKit

/// Soft HT SoftShishitoCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShishitoCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShuBlooms(on: root)
        addShuStems(on: root)
        addShuLeaves(on: root)
        addShuBees(on: root)
        addShuDew(on: root)
        addShuGrass(on: root)
        addShuButterfly(on: root)
        addShuStone(on: root)
        addShuSoil(on: root)
        addShuCloth(on: root)
        addShuBase(on: root)
        addShuShadow(on: root)
        polishSoftShishitoCrestMaterials(on: root)
    }

    private static func addShuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShishitoCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShuStems(on root: SCNNode) {
        if root.childNode(withName: "htShuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShishitoCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShishitoCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShuBees(on root: SCNNode) {
        if root.childNode(withName: "htShuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShishitoCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShuDew(on root: SCNNode) {
        if root.childNode(withName: "htShuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShishitoCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShuGrass(on root: SCNNode) {
        if root.childNode(withName: "htShuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShishitoCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShishitoCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShuStone(on root: SCNNode) {
        if root.childNode(withName: "htShuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShishitoCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShuSoil(on root: SCNNode) {
        if root.childNode(withName: "htShuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShuCloth(on root: SCNNode) {
        if root.childNode(withName: "htShuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShuBase(on root: SCNNode) {
        if root.childNode(withName: "htShuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShuShadow(on root: SCNNode) {
        if root.childNode(withName: "htShuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShishitoCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShishitoCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
